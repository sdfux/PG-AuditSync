
            CREATE TABLE _gbo_audit_log (
                id SERIAL PRIMARY KEY,
                event_type CHAR(6) CHECK (event_type IN ('INSERT', 'UPDATE', 'DELETE')), 
                table_name TEXT NOT NULL,
                keys TEXT[] NOT NULL,  
                key_value TEXT[],
                changed_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
                status boolean DEFAULT FALSE,
                group_id INT NOT NULL,
                key_value_old TEXT[]
            );
            
            
        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t002_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t002',
                    ARRAY['col003', 'col008'],
                    ARRAY[NEW.col003::TEXT, NEW.col008::TEXT],
                    16
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t002',
                    ARRAY['col003', 'col008'],
                    ARRAY[NEW.col003::TEXT, NEW.col008::TEXT],
                    16,
                    ARRAY[OLD.col003::TEXT, OLD.col008::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t002',
                    ARRAY['col003', 'col008'],
                    16,
                    ARRAY[OLD.col003::TEXT, OLD.col008::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t002_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t002
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t002_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t024_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t024',
                    ARRAY['col005', 'col006'],
                    ARRAY[NEW.col005::TEXT, NEW.col006::TEXT],
                    16
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t024',
                    ARRAY['col005', 'col006'],
                    ARRAY[NEW.col005::TEXT, NEW.col006::TEXT],
                    16,
                    ARRAY[OLD.col005::TEXT, OLD.col006::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t024',
                    ARRAY['col005', 'col006'],
                    16,
                    ARRAY[OLD.col005::TEXT, OLD.col006::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t024_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t024
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t024_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t038_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t038',
                    ARRAY['col006', 'col009'],
                    ARRAY[NEW.col006::TEXT, NEW.col009::TEXT],
                    16
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t038',
                    ARRAY['col006', 'col009'],
                    ARRAY[NEW.col006::TEXT, NEW.col009::TEXT],
                    16,
                    ARRAY[OLD.col006::TEXT, OLD.col009::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t038',
                    ARRAY['col006', 'col009'],
                    16,
                    ARRAY[OLD.col006::TEXT, OLD.col009::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t038_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t038
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t038_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t054_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t054',
                    ARRAY['col007'],
                    ARRAY[NEW.col007::TEXT],
                    16
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t054',
                    ARRAY['col007'],
                    ARRAY[NEW.col007::TEXT],
                    16,
                    ARRAY[OLD.col007::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t054',
                    ARRAY['col007'],
                    16,
                    ARRAY[OLD.col007::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t054_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t054
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t054_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t063_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t063',
                    ARRAY['col001', 'col003', 'col007'],
                    ARRAY[NEW.col001::TEXT, NEW.col003::TEXT, NEW.col007::TEXT],
                    16
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t063',
                    ARRAY['col001', 'col003', 'col007'],
                    ARRAY[NEW.col001::TEXT, NEW.col003::TEXT, NEW.col007::TEXT],
                    16,
                    ARRAY[OLD.col001::TEXT, OLD.col003::TEXT, OLD.col007::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t063',
                    ARRAY['col001', 'col003', 'col007'],
                    16,
                    ARRAY[OLD.col001::TEXT, OLD.col003::TEXT, OLD.col007::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t063_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t063
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t063_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t001_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t001',
                    ARRAY['col001'],
                    ARRAY[NEW.col001::TEXT],
                    8
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t001',
                    ARRAY['col001'],
                    ARRAY[NEW.col001::TEXT],
                    8,
                    ARRAY[OLD.col001::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t001',
                    ARRAY['col001'],
                    8,
                    ARRAY[OLD.col001::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t001_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t001
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t001_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t003_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t003',
                    ARRAY['col012'],
                    ARRAY[NEW.col012::TEXT],
                    8
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t003',
                    ARRAY['col012'],
                    ARRAY[NEW.col012::TEXT],
                    8,
                    ARRAY[OLD.col012::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t003',
                    ARRAY['col012'],
                    8,
                    ARRAY[OLD.col012::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t003_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t003
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t003_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t004_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t004',
                    ARRAY['col003'],
                    ARRAY[NEW.col003::TEXT],
                    3
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t004',
                    ARRAY['col003'],
                    ARRAY[NEW.col003::TEXT],
                    3,
                    ARRAY[OLD.col003::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t004',
                    ARRAY['col003'],
                    3,
                    ARRAY[OLD.col003::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t004_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t004
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t004_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t005_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t005',
                    ARRAY['col003'],
                    ARRAY[NEW.col003::TEXT],
                    9
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t005',
                    ARRAY['col003'],
                    ARRAY[NEW.col003::TEXT],
                    9,
                    ARRAY[OLD.col003::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t005',
                    ARRAY['col003'],
                    9,
                    ARRAY[OLD.col003::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t005_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t005
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t005_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t006_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t006',
                    ARRAY['col006', 'col008', 'col018'],
                    ARRAY[NEW.col006::TEXT, NEW.col008::TEXT, NEW.col018::TEXT],
                    11
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t006',
                    ARRAY['col006', 'col008', 'col018'],
                    ARRAY[NEW.col006::TEXT, NEW.col008::TEXT, NEW.col018::TEXT],
                    11,
                    ARRAY[OLD.col006::TEXT, OLD.col008::TEXT, OLD.col018::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t006',
                    ARRAY['col006', 'col008', 'col018'],
                    11,
                    ARRAY[OLD.col006::TEXT, OLD.col008::TEXT, OLD.col018::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t006_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t006
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t006_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t007_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t007',
                    ARRAY['col003'],
                    ARRAY[NEW.col003::TEXT],
                    4
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t007',
                    ARRAY['col003'],
                    ARRAY[NEW.col003::TEXT],
                    4,
                    ARRAY[OLD.col003::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t007',
                    ARRAY['col003'],
                    4,
                    ARRAY[OLD.col003::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t007_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t007
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t007_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t008_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t008',
                    ARRAY['col001', 'col013'],
                    ARRAY[NEW.col001::TEXT, NEW.col013::TEXT],
                    4
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t008',
                    ARRAY['col001', 'col013'],
                    ARRAY[NEW.col001::TEXT, NEW.col013::TEXT],
                    4,
                    ARRAY[OLD.col001::TEXT, OLD.col013::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t008',
                    ARRAY['col001', 'col013'],
                    4,
                    ARRAY[OLD.col001::TEXT, OLD.col013::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t008_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t008
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t008_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t009_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t009',
                    ARRAY['col014'],
                    ARRAY[NEW.col014::TEXT],
                    7
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t009',
                    ARRAY['col014'],
                    ARRAY[NEW.col014::TEXT],
                    7,
                    ARRAY[OLD.col014::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t009',
                    ARRAY['col014'],
                    7,
                    ARRAY[OLD.col014::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t009_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t009
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t009_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t010_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t010',
                    ARRAY['col009'],
                    ARRAY[NEW.col009::TEXT],
                    3
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t010',
                    ARRAY['col009'],
                    ARRAY[NEW.col009::TEXT],
                    3,
                    ARRAY[OLD.col009::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t010',
                    ARRAY['col009'],
                    3,
                    ARRAY[OLD.col009::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t010_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t010
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t010_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t011_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t011',
                    ARRAY['col006'],
                    ARRAY[NEW.col006::TEXT],
                    4
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t011',
                    ARRAY['col006'],
                    ARRAY[NEW.col006::TEXT],
                    4,
                    ARRAY[OLD.col006::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t011',
                    ARRAY['col006'],
                    4,
                    ARRAY[OLD.col006::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t011_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t011
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t011_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t012_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t012',
                    ARRAY['col005'],
                    ARRAY[NEW.col005::TEXT],
                    10
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t012',
                    ARRAY['col005'],
                    ARRAY[NEW.col005::TEXT],
                    10,
                    ARRAY[OLD.col005::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t012',
                    ARRAY['col005'],
                    10,
                    ARRAY[OLD.col005::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t012_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t012
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t012_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t013_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t013',
                    ARRAY['col001', 'col013'],
                    ARRAY[NEW.col001::TEXT, NEW.col013::TEXT],
                    12
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t013',
                    ARRAY['col001', 'col013'],
                    ARRAY[NEW.col001::TEXT, NEW.col013::TEXT],
                    12,
                    ARRAY[OLD.col001::TEXT, OLD.col013::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t013',
                    ARRAY['col001', 'col013'],
                    12,
                    ARRAY[OLD.col001::TEXT, OLD.col013::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t013_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t013
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t013_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t014_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t014',
                    ARRAY['col004', 'col007', 'col012'],
                    ARRAY[NEW.col004::TEXT, NEW.col007::TEXT, NEW.col012::TEXT],
                    4
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t014',
                    ARRAY['col004', 'col007', 'col012'],
                    ARRAY[NEW.col004::TEXT, NEW.col007::TEXT, NEW.col012::TEXT],
                    4,
                    ARRAY[OLD.col004::TEXT, OLD.col007::TEXT, OLD.col012::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t014',
                    ARRAY['col004', 'col007', 'col012'],
                    4,
                    ARRAY[OLD.col004::TEXT, OLD.col007::TEXT, OLD.col012::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t014_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t014
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t014_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t015_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t015',
                    ARRAY['col010', 'col021'],
                    ARRAY[NEW.col010::TEXT, NEW.col021::TEXT],
                    12
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t015',
                    ARRAY['col010', 'col021'],
                    ARRAY[NEW.col010::TEXT, NEW.col021::TEXT],
                    12,
                    ARRAY[OLD.col010::TEXT, OLD.col021::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t015',
                    ARRAY['col010', 'col021'],
                    12,
                    ARRAY[OLD.col010::TEXT, OLD.col021::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t015_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t015
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t015_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t016_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t016',
                    ARRAY['col001', 'col019'],
                    ARRAY[NEW.col001::TEXT, NEW.col019::TEXT],
                    9
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t016',
                    ARRAY['col001', 'col019'],
                    ARRAY[NEW.col001::TEXT, NEW.col019::TEXT],
                    9,
                    ARRAY[OLD.col001::TEXT, OLD.col019::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t016',
                    ARRAY['col001', 'col019'],
                    9,
                    ARRAY[OLD.col001::TEXT, OLD.col019::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t016_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t016
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t016_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t017_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t017',
                    ARRAY['col004', 'col011', 'col025'],
                    ARRAY[NEW.col004::TEXT, NEW.col011::TEXT, NEW.col025::TEXT],
                    6
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t017',
                    ARRAY['col004', 'col011', 'col025'],
                    ARRAY[NEW.col004::TEXT, NEW.col011::TEXT, NEW.col025::TEXT],
                    6,
                    ARRAY[OLD.col004::TEXT, OLD.col011::TEXT, OLD.col025::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t017',
                    ARRAY['col004', 'col011', 'col025'],
                    6,
                    ARRAY[OLD.col004::TEXT, OLD.col011::TEXT, OLD.col025::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t017_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t017
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t017_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t018_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t018',
                    ARRAY['col005', 'col014', 'col015'],
                    ARRAY[NEW.col005::TEXT, NEW.col014::TEXT, NEW.col015::TEXT],
                    11
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t018',
                    ARRAY['col005', 'col014', 'col015'],
                    ARRAY[NEW.col005::TEXT, NEW.col014::TEXT, NEW.col015::TEXT],
                    11,
                    ARRAY[OLD.col005::TEXT, OLD.col014::TEXT, OLD.col015::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t018',
                    ARRAY['col005', 'col014', 'col015'],
                    11,
                    ARRAY[OLD.col005::TEXT, OLD.col014::TEXT, OLD.col015::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t018_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t018
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t018_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t019_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t019',
                    ARRAY['col001', 'col002'],
                    ARRAY[NEW.col001::TEXT, NEW.col002::TEXT],
                    6
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t019',
                    ARRAY['col001', 'col002'],
                    ARRAY[NEW.col001::TEXT, NEW.col002::TEXT],
                    6,
                    ARRAY[OLD.col001::TEXT, OLD.col002::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t019',
                    ARRAY['col001', 'col002'],
                    6,
                    ARRAY[OLD.col001::TEXT, OLD.col002::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t019_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t019
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t019_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t020_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t020',
                    ARRAY['col020'],
                    ARRAY[NEW.col020::TEXT],
                    13
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t020',
                    ARRAY['col020'],
                    ARRAY[NEW.col020::TEXT],
                    13,
                    ARRAY[OLD.col020::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t020',
                    ARRAY['col020'],
                    13,
                    ARRAY[OLD.col020::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t020_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t020
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t020_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t021_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t021',
                    ARRAY['col001', 'col009'],
                    ARRAY[NEW.col001::TEXT, NEW.col009::TEXT],
                    3
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t021',
                    ARRAY['col001', 'col009'],
                    ARRAY[NEW.col001::TEXT, NEW.col009::TEXT],
                    3,
                    ARRAY[OLD.col001::TEXT, OLD.col009::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t021',
                    ARRAY['col001', 'col009'],
                    3,
                    ARRAY[OLD.col001::TEXT, OLD.col009::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t021_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t021
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t021_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t022_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t022',
                    ARRAY['col014'],
                    ARRAY[NEW.col014::TEXT],
                    13
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t022',
                    ARRAY['col014'],
                    ARRAY[NEW.col014::TEXT],
                    13,
                    ARRAY[OLD.col014::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t022',
                    ARRAY['col014'],
                    13,
                    ARRAY[OLD.col014::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t022_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t022
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t022_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t023_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t023',
                    ARRAY['col008'],
                    ARRAY[NEW.col008::TEXT],
                    9
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t023',
                    ARRAY['col008'],
                    ARRAY[NEW.col008::TEXT],
                    9,
                    ARRAY[OLD.col008::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t023',
                    ARRAY['col008'],
                    9,
                    ARRAY[OLD.col008::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t023_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t023
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t023_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t025_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t025',
                    ARRAY['col003', 'col006'],
                    ARRAY[NEW.col003::TEXT, NEW.col006::TEXT],
                    10
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t025',
                    ARRAY['col003', 'col006'],
                    ARRAY[NEW.col003::TEXT, NEW.col006::TEXT],
                    10,
                    ARRAY[OLD.col003::TEXT, OLD.col006::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t025',
                    ARRAY['col003', 'col006'],
                    10,
                    ARRAY[OLD.col003::TEXT, OLD.col006::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t025_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t025
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t025_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t026_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t026',
                    ARRAY['col015'],
                    ARRAY[NEW.col015::TEXT],
                    15
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t026',
                    ARRAY['col015'],
                    ARRAY[NEW.col015::TEXT],
                    15,
                    ARRAY[OLD.col015::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t026',
                    ARRAY['col015'],
                    15,
                    ARRAY[OLD.col015::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t026_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t026
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t026_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t027_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t027',
                    ARRAY['col007', 'col010', 'col014'],
                    ARRAY[NEW.col007::TEXT, NEW.col010::TEXT, NEW.col014::TEXT],
                    3
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t027',
                    ARRAY['col007', 'col010', 'col014'],
                    ARRAY[NEW.col007::TEXT, NEW.col010::TEXT, NEW.col014::TEXT],
                    3,
                    ARRAY[OLD.col007::TEXT, OLD.col010::TEXT, OLD.col014::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t027',
                    ARRAY['col007', 'col010', 'col014'],
                    3,
                    ARRAY[OLD.col007::TEXT, OLD.col010::TEXT, OLD.col014::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t027_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t027
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t027_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t028_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t028',
                    ARRAY['col005', 'col010'],
                    ARRAY[NEW.col005::TEXT, NEW.col010::TEXT],
                    15
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t028',
                    ARRAY['col005', 'col010'],
                    ARRAY[NEW.col005::TEXT, NEW.col010::TEXT],
                    15,
                    ARRAY[OLD.col005::TEXT, OLD.col010::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t028',
                    ARRAY['col005', 'col010'],
                    15,
                    ARRAY[OLD.col005::TEXT, OLD.col010::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t028_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t028
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t028_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t029_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t029',
                    ARRAY['col002', 'col008', 'col014'],
                    ARRAY[NEW.col002::TEXT, NEW.col008::TEXT, NEW.col014::TEXT],
                    5
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t029',
                    ARRAY['col002', 'col008', 'col014'],
                    ARRAY[NEW.col002::TEXT, NEW.col008::TEXT, NEW.col014::TEXT],
                    5,
                    ARRAY[OLD.col002::TEXT, OLD.col008::TEXT, OLD.col014::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t029',
                    ARRAY['col002', 'col008', 'col014'],
                    5,
                    ARRAY[OLD.col002::TEXT, OLD.col008::TEXT, OLD.col014::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t029_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t029
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t029_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t030_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t030',
                    ARRAY['col018'],
                    ARRAY[NEW.col018::TEXT],
                    9
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t030',
                    ARRAY['col018'],
                    ARRAY[NEW.col018::TEXT],
                    9,
                    ARRAY[OLD.col018::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t030',
                    ARRAY['col018'],
                    9,
                    ARRAY[OLD.col018::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t030_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t030
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t030_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t031_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t031',
                    ARRAY['col009', 'col012'],
                    ARRAY[NEW.col009::TEXT, NEW.col012::TEXT],
                    1
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t031',
                    ARRAY['col009', 'col012'],
                    ARRAY[NEW.col009::TEXT, NEW.col012::TEXT],
                    1,
                    ARRAY[OLD.col009::TEXT, OLD.col012::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t031',
                    ARRAY['col009', 'col012'],
                    1,
                    ARRAY[OLD.col009::TEXT, OLD.col012::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t031_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t031
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t031_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t032_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t032',
                    ARRAY['col012', 'col020'],
                    ARRAY[NEW.col012::TEXT, NEW.col020::TEXT],
                    6
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t032',
                    ARRAY['col012', 'col020'],
                    ARRAY[NEW.col012::TEXT, NEW.col020::TEXT],
                    6,
                    ARRAY[OLD.col012::TEXT, OLD.col020::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t032',
                    ARRAY['col012', 'col020'],
                    6,
                    ARRAY[OLD.col012::TEXT, OLD.col020::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t032_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t032
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t032_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t033_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t033',
                    ARRAY['col003', 'col010', 'col012'],
                    ARRAY[NEW.col003::TEXT, NEW.col010::TEXT, NEW.col012::TEXT],
                    14
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t033',
                    ARRAY['col003', 'col010', 'col012'],
                    ARRAY[NEW.col003::TEXT, NEW.col010::TEXT, NEW.col012::TEXT],
                    14,
                    ARRAY[OLD.col003::TEXT, OLD.col010::TEXT, OLD.col012::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t033',
                    ARRAY['col003', 'col010', 'col012'],
                    14,
                    ARRAY[OLD.col003::TEXT, OLD.col010::TEXT, OLD.col012::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t033_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t033
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t033_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t034_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t034',
                    ARRAY['col002'],
                    ARRAY[NEW.col002::TEXT],
                    11
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t034',
                    ARRAY['col002'],
                    ARRAY[NEW.col002::TEXT],
                    11,
                    ARRAY[OLD.col002::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t034',
                    ARRAY['col002'],
                    11,
                    ARRAY[OLD.col002::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t034_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t034
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t034_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t035_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t035',
                    ARRAY['col002', 'col003', 'col005'],
                    ARRAY[NEW.col002::TEXT, NEW.col003::TEXT, NEW.col005::TEXT],
                    13
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t035',
                    ARRAY['col002', 'col003', 'col005'],
                    ARRAY[NEW.col002::TEXT, NEW.col003::TEXT, NEW.col005::TEXT],
                    13,
                    ARRAY[OLD.col002::TEXT, OLD.col003::TEXT, OLD.col005::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t035',
                    ARRAY['col002', 'col003', 'col005'],
                    13,
                    ARRAY[OLD.col002::TEXT, OLD.col003::TEXT, OLD.col005::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t035_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t035
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t035_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t036_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t036',
                    ARRAY['col018'],
                    ARRAY[NEW.col018::TEXT],
                    15
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t036',
                    ARRAY['col018'],
                    ARRAY[NEW.col018::TEXT],
                    15,
                    ARRAY[OLD.col018::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t036',
                    ARRAY['col018'],
                    15,
                    ARRAY[OLD.col018::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t036_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t036
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t036_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t037_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t037',
                    ARRAY['col002', 'col004'],
                    ARRAY[NEW.col002::TEXT, NEW.col004::TEXT],
                    14
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t037',
                    ARRAY['col002', 'col004'],
                    ARRAY[NEW.col002::TEXT, NEW.col004::TEXT],
                    14,
                    ARRAY[OLD.col002::TEXT, OLD.col004::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t037',
                    ARRAY['col002', 'col004'],
                    14,
                    ARRAY[OLD.col002::TEXT, OLD.col004::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t037_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t037
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t037_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t039_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t039',
                    ARRAY['col004'],
                    ARRAY[NEW.col004::TEXT],
                    10
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t039',
                    ARRAY['col004'],
                    ARRAY[NEW.col004::TEXT],
                    10,
                    ARRAY[OLD.col004::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t039',
                    ARRAY['col004'],
                    10,
                    ARRAY[OLD.col004::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t039_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t039
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t039_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t040_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t040',
                    ARRAY['col010'],
                    ARRAY[NEW.col010::TEXT],
                    3
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t040',
                    ARRAY['col010'],
                    ARRAY[NEW.col010::TEXT],
                    3,
                    ARRAY[OLD.col010::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t040',
                    ARRAY['col010'],
                    3,
                    ARRAY[OLD.col010::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t040_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t040
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t040_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t041_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t041',
                    ARRAY['col002'],
                    ARRAY[NEW.col002::TEXT],
                    4
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t041',
                    ARRAY['col002'],
                    ARRAY[NEW.col002::TEXT],
                    4,
                    ARRAY[OLD.col002::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t041',
                    ARRAY['col002'],
                    4,
                    ARRAY[OLD.col002::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t041_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t041
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t041_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t042_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t042',
                    ARRAY['col004', 'col006'],
                    ARRAY[NEW.col004::TEXT, NEW.col006::TEXT],
                    15
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t042',
                    ARRAY['col004', 'col006'],
                    ARRAY[NEW.col004::TEXT, NEW.col006::TEXT],
                    15,
                    ARRAY[OLD.col004::TEXT, OLD.col006::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t042',
                    ARRAY['col004', 'col006'],
                    15,
                    ARRAY[OLD.col004::TEXT, OLD.col006::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t042_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t042
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t042_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t043_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t043',
                    ARRAY['col002', 'col006'],
                    ARRAY[NEW.col002::TEXT, NEW.col006::TEXT],
                    14
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t043',
                    ARRAY['col002', 'col006'],
                    ARRAY[NEW.col002::TEXT, NEW.col006::TEXT],
                    14,
                    ARRAY[OLD.col002::TEXT, OLD.col006::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t043',
                    ARRAY['col002', 'col006'],
                    14,
                    ARRAY[OLD.col002::TEXT, OLD.col006::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t043_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t043
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t043_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t044_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t044',
                    ARRAY['col001', 'col002', 'col009'],
                    ARRAY[NEW.col001::TEXT, NEW.col002::TEXT, NEW.col009::TEXT],
                    13
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t044',
                    ARRAY['col001', 'col002', 'col009'],
                    ARRAY[NEW.col001::TEXT, NEW.col002::TEXT, NEW.col009::TEXT],
                    13,
                    ARRAY[OLD.col001::TEXT, OLD.col002::TEXT, OLD.col009::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t044',
                    ARRAY['col001', 'col002', 'col009'],
                    13,
                    ARRAY[OLD.col001::TEXT, OLD.col002::TEXT, OLD.col009::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t044_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t044
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t044_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t045_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t045',
                    ARRAY['col003'],
                    ARRAY[NEW.col003::TEXT],
                    8
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t045',
                    ARRAY['col003'],
                    ARRAY[NEW.col003::TEXT],
                    8,
                    ARRAY[OLD.col003::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t045',
                    ARRAY['col003'],
                    8,
                    ARRAY[OLD.col003::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t045_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t045
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t045_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t046_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t046',
                    ARRAY['col002', 'col004', 'col009'],
                    ARRAY[NEW.col002::TEXT, NEW.col004::TEXT, NEW.col009::TEXT],
                    12
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t046',
                    ARRAY['col002', 'col004', 'col009'],
                    ARRAY[NEW.col002::TEXT, NEW.col004::TEXT, NEW.col009::TEXT],
                    12,
                    ARRAY[OLD.col002::TEXT, OLD.col004::TEXT, OLD.col009::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t046',
                    ARRAY['col002', 'col004', 'col009'],
                    12,
                    ARRAY[OLD.col002::TEXT, OLD.col004::TEXT, OLD.col009::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t046_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t046
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t046_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t047_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t047',
                    ARRAY['col014'],
                    ARRAY[NEW.col014::TEXT],
                    10
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t047',
                    ARRAY['col014'],
                    ARRAY[NEW.col014::TEXT],
                    10,
                    ARRAY[OLD.col014::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t047',
                    ARRAY['col014'],
                    10,
                    ARRAY[OLD.col014::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t047_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t047
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t047_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t048_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t048',
                    ARRAY['col001', 'col007'],
                    ARRAY[NEW.col001::TEXT, NEW.col007::TEXT],
                    6
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t048',
                    ARRAY['col001', 'col007'],
                    ARRAY[NEW.col001::TEXT, NEW.col007::TEXT],
                    6,
                    ARRAY[OLD.col001::TEXT, OLD.col007::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t048',
                    ARRAY['col001', 'col007'],
                    6,
                    ARRAY[OLD.col001::TEXT, OLD.col007::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t048_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t048
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t048_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t049_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t049',
                    ARRAY['col025'],
                    ARRAY[NEW.col025::TEXT],
                    4
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t049',
                    ARRAY['col025'],
                    ARRAY[NEW.col025::TEXT],
                    4,
                    ARRAY[OLD.col025::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t049',
                    ARRAY['col025'],
                    4,
                    ARRAY[OLD.col025::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t049_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t049
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t049_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t050_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t050',
                    ARRAY['col010'],
                    ARRAY[NEW.col010::TEXT],
                    3
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t050',
                    ARRAY['col010'],
                    ARRAY[NEW.col010::TEXT],
                    3,
                    ARRAY[OLD.col010::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t050',
                    ARRAY['col010'],
                    3,
                    ARRAY[OLD.col010::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t050_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t050
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t050_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t051_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t051',
                    ARRAY['col006', 'col013', 'col019'],
                    ARRAY[NEW.col006::TEXT, NEW.col013::TEXT, NEW.col019::TEXT],
                    7
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t051',
                    ARRAY['col006', 'col013', 'col019'],
                    ARRAY[NEW.col006::TEXT, NEW.col013::TEXT, NEW.col019::TEXT],
                    7,
                    ARRAY[OLD.col006::TEXT, OLD.col013::TEXT, OLD.col019::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t051',
                    ARRAY['col006', 'col013', 'col019'],
                    7,
                    ARRAY[OLD.col006::TEXT, OLD.col013::TEXT, OLD.col019::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t051_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t051
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t051_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t052_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t052',
                    ARRAY['col017'],
                    ARRAY[NEW.col017::TEXT],
                    10
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t052',
                    ARRAY['col017'],
                    ARRAY[NEW.col017::TEXT],
                    10,
                    ARRAY[OLD.col017::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t052',
                    ARRAY['col017'],
                    10,
                    ARRAY[OLD.col017::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t052_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t052
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t052_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t053_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t053',
                    ARRAY['col003', 'col004', 'col021'],
                    ARRAY[NEW.col003::TEXT, NEW.col004::TEXT, NEW.col021::TEXT],
                    12
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t053',
                    ARRAY['col003', 'col004', 'col021'],
                    ARRAY[NEW.col003::TEXT, NEW.col004::TEXT, NEW.col021::TEXT],
                    12,
                    ARRAY[OLD.col003::TEXT, OLD.col004::TEXT, OLD.col021::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t053',
                    ARRAY['col003', 'col004', 'col021'],
                    12,
                    ARRAY[OLD.col003::TEXT, OLD.col004::TEXT, OLD.col021::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t053_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t053
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t053_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t055_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t055',
                    ARRAY['col006'],
                    ARRAY[NEW.col006::TEXT],
                    9
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t055',
                    ARRAY['col006'],
                    ARRAY[NEW.col006::TEXT],
                    9,
                    ARRAY[OLD.col006::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t055',
                    ARRAY['col006'],
                    9,
                    ARRAY[OLD.col006::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t055_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t055
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t055_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t056_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t056',
                    ARRAY['col001', 'col007', 'col020'],
                    ARRAY[NEW.col001::TEXT, NEW.col007::TEXT, NEW.col020::TEXT],
                    7
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t056',
                    ARRAY['col001', 'col007', 'col020'],
                    ARRAY[NEW.col001::TEXT, NEW.col007::TEXT, NEW.col020::TEXT],
                    7,
                    ARRAY[OLD.col001::TEXT, OLD.col007::TEXT, OLD.col020::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t056',
                    ARRAY['col001', 'col007', 'col020'],
                    7,
                    ARRAY[OLD.col001::TEXT, OLD.col007::TEXT, OLD.col020::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t056_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t056
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t056_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t057_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t057',
                    ARRAY['col001'],
                    ARRAY[NEW.col001::TEXT],
                    15
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t057',
                    ARRAY['col001'],
                    ARRAY[NEW.col001::TEXT],
                    15,
                    ARRAY[OLD.col001::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t057',
                    ARRAY['col001'],
                    15,
                    ARRAY[OLD.col001::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t057_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t057
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t057_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t058_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t058',
                    ARRAY['col001', 'col002', 'col007'],
                    ARRAY[NEW.col001::TEXT, NEW.col002::TEXT, NEW.col007::TEXT],
                    8
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t058',
                    ARRAY['col001', 'col002', 'col007'],
                    ARRAY[NEW.col001::TEXT, NEW.col002::TEXT, NEW.col007::TEXT],
                    8,
                    ARRAY[OLD.col001::TEXT, OLD.col002::TEXT, OLD.col007::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t058',
                    ARRAY['col001', 'col002', 'col007'],
                    8,
                    ARRAY[OLD.col001::TEXT, OLD.col002::TEXT, OLD.col007::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t058_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t058
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t058_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t059_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t059',
                    ARRAY['col018'],
                    ARRAY[NEW.col018::TEXT],
                    5
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t059',
                    ARRAY['col018'],
                    ARRAY[NEW.col018::TEXT],
                    5,
                    ARRAY[OLD.col018::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t059',
                    ARRAY['col018'],
                    5,
                    ARRAY[OLD.col018::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t059_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t059
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t059_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t060_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t060',
                    ARRAY['col006', 'col013', 'col017'],
                    ARRAY[NEW.col006::TEXT, NEW.col013::TEXT, NEW.col017::TEXT],
                    9
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t060',
                    ARRAY['col006', 'col013', 'col017'],
                    ARRAY[NEW.col006::TEXT, NEW.col013::TEXT, NEW.col017::TEXT],
                    9,
                    ARRAY[OLD.col006::TEXT, OLD.col013::TEXT, OLD.col017::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t060',
                    ARRAY['col006', 'col013', 'col017'],
                    9,
                    ARRAY[OLD.col006::TEXT, OLD.col013::TEXT, OLD.col017::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t060_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t060
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t060_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t061_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t061',
                    ARRAY['col012', 'col020', 'col022'],
                    ARRAY[NEW.col012::TEXT, NEW.col020::TEXT, NEW.col022::TEXT],
                    6
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t061',
                    ARRAY['col012', 'col020', 'col022'],
                    ARRAY[NEW.col012::TEXT, NEW.col020::TEXT, NEW.col022::TEXT],
                    6,
                    ARRAY[OLD.col012::TEXT, OLD.col020::TEXT, OLD.col022::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t061',
                    ARRAY['col012', 'col020', 'col022'],
                    6,
                    ARRAY[OLD.col012::TEXT, OLD.col020::TEXT, OLD.col022::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t061_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t061
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t061_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t062_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t062',
                    ARRAY['col018', 'col020', 'col024'],
                    ARRAY[NEW.col018::TEXT, NEW.col020::TEXT, NEW.col024::TEXT],
                    7
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t062',
                    ARRAY['col018', 'col020', 'col024'],
                    ARRAY[NEW.col018::TEXT, NEW.col020::TEXT, NEW.col024::TEXT],
                    7,
                    ARRAY[OLD.col018::TEXT, OLD.col020::TEXT, OLD.col024::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t062',
                    ARRAY['col018', 'col020', 'col024'],
                    7,
                    ARRAY[OLD.col018::TEXT, OLD.col020::TEXT, OLD.col024::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t062_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t062
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t062_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t064_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t064',
                    ARRAY['col016'],
                    ARRAY[NEW.col016::TEXT],
                    8
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t064',
                    ARRAY['col016'],
                    ARRAY[NEW.col016::TEXT],
                    8,
                    ARRAY[OLD.col016::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t064',
                    ARRAY['col016'],
                    8,
                    ARRAY[OLD.col016::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t064_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t064
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t064_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t065_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t065',
                    ARRAY['col012'],
                    ARRAY[NEW.col012::TEXT],
                    14
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t065',
                    ARRAY['col012'],
                    ARRAY[NEW.col012::TEXT],
                    14,
                    ARRAY[OLD.col012::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t065',
                    ARRAY['col012'],
                    14,
                    ARRAY[OLD.col012::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t065_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t065
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t065_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t066_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t066',
                    ARRAY['col005'],
                    ARRAY[NEW.col005::TEXT],
                    3
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t066',
                    ARRAY['col005'],
                    ARRAY[NEW.col005::TEXT],
                    3,
                    ARRAY[OLD.col005::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t066',
                    ARRAY['col005'],
                    3,
                    ARRAY[OLD.col005::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t066_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t066
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t066_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t067_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t067',
                    ARRAY['col003', 'col004'],
                    ARRAY[NEW.col003::TEXT, NEW.col004::TEXT],
                    9
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t067',
                    ARRAY['col003', 'col004'],
                    ARRAY[NEW.col003::TEXT, NEW.col004::TEXT],
                    9,
                    ARRAY[OLD.col003::TEXT, OLD.col004::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t067',
                    ARRAY['col003', 'col004'],
                    9,
                    ARRAY[OLD.col003::TEXT, OLD.col004::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t067_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t067
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t067_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t068_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t068',
                    ARRAY['col003', 'col005', 'col006'],
                    ARRAY[NEW.col003::TEXT, NEW.col005::TEXT, NEW.col006::TEXT],
                    3
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t068',
                    ARRAY['col003', 'col005', 'col006'],
                    ARRAY[NEW.col003::TEXT, NEW.col005::TEXT, NEW.col006::TEXT],
                    3,
                    ARRAY[OLD.col003::TEXT, OLD.col005::TEXT, OLD.col006::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t068',
                    ARRAY['col003', 'col005', 'col006'],
                    3,
                    ARRAY[OLD.col003::TEXT, OLD.col005::TEXT, OLD.col006::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t068_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t068
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t068_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t069_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t069',
                    ARRAY['col008'],
                    ARRAY[NEW.col008::TEXT],
                    8
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t069',
                    ARRAY['col008'],
                    ARRAY[NEW.col008::TEXT],
                    8,
                    ARRAY[OLD.col008::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t069',
                    ARRAY['col008'],
                    8,
                    ARRAY[OLD.col008::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t069_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t069
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t069_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t070_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t070',
                    ARRAY['col003', 'col006', 'col018'],
                    ARRAY[NEW.col003::TEXT, NEW.col006::TEXT, NEW.col018::TEXT],
                    8
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t070',
                    ARRAY['col003', 'col006', 'col018'],
                    ARRAY[NEW.col003::TEXT, NEW.col006::TEXT, NEW.col018::TEXT],
                    8,
                    ARRAY[OLD.col003::TEXT, OLD.col006::TEXT, OLD.col018::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t070',
                    ARRAY['col003', 'col006', 'col018'],
                    8,
                    ARRAY[OLD.col003::TEXT, OLD.col006::TEXT, OLD.col018::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t070_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t070
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t070_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t071_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t071',
                    ARRAY['col013'],
                    ARRAY[NEW.col013::TEXT],
                    15
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t071',
                    ARRAY['col013'],
                    ARRAY[NEW.col013::TEXT],
                    15,
                    ARRAY[OLD.col013::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t071',
                    ARRAY['col013'],
                    15,
                    ARRAY[OLD.col013::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t071_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t071
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t071_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t072_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t072',
                    ARRAY['col008', 'col013', 'col021'],
                    ARRAY[NEW.col008::TEXT, NEW.col013::TEXT, NEW.col021::TEXT],
                    11
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t072',
                    ARRAY['col008', 'col013', 'col021'],
                    ARRAY[NEW.col008::TEXT, NEW.col013::TEXT, NEW.col021::TEXT],
                    11,
                    ARRAY[OLD.col008::TEXT, OLD.col013::TEXT, OLD.col021::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t072',
                    ARRAY['col008', 'col013', 'col021'],
                    11,
                    ARRAY[OLD.col008::TEXT, OLD.col013::TEXT, OLD.col021::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t072_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t072
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t072_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t073_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t073',
                    ARRAY['col016'],
                    ARRAY[NEW.col016::TEXT],
                    6
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t073',
                    ARRAY['col016'],
                    ARRAY[NEW.col016::TEXT],
                    6,
                    ARRAY[OLD.col016::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t073',
                    ARRAY['col016'],
                    6,
                    ARRAY[OLD.col016::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t073_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t073
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t073_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t074_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t074',
                    ARRAY['col009', 'col010', 'col011'],
                    ARRAY[NEW.col009::TEXT, NEW.col010::TEXT, NEW.col011::TEXT],
                    11
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t074',
                    ARRAY['col009', 'col010', 'col011'],
                    ARRAY[NEW.col009::TEXT, NEW.col010::TEXT, NEW.col011::TEXT],
                    11,
                    ARRAY[OLD.col009::TEXT, OLD.col010::TEXT, OLD.col011::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t074',
                    ARRAY['col009', 'col010', 'col011'],
                    11,
                    ARRAY[OLD.col009::TEXT, OLD.col010::TEXT, OLD.col011::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t074_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t074
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t074_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t075_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t075',
                    ARRAY['col018'],
                    ARRAY[NEW.col018::TEXT],
                    3
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t075',
                    ARRAY['col018'],
                    ARRAY[NEW.col018::TEXT],
                    3,
                    ARRAY[OLD.col018::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t075',
                    ARRAY['col018'],
                    3,
                    ARRAY[OLD.col018::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t075_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t075
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t075_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t076_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t076',
                    ARRAY['col021', 'col027'],
                    ARRAY[NEW.col021::TEXT, NEW.col027::TEXT],
                    10
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t076',
                    ARRAY['col021', 'col027'],
                    ARRAY[NEW.col021::TEXT, NEW.col027::TEXT],
                    10,
                    ARRAY[OLD.col021::TEXT, OLD.col027::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t076',
                    ARRAY['col021', 'col027'],
                    10,
                    ARRAY[OLD.col021::TEXT, OLD.col027::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t076_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t076
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t076_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t077_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t077',
                    ARRAY['col027'],
                    ARRAY[NEW.col027::TEXT],
                    5
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t077',
                    ARRAY['col027'],
                    ARRAY[NEW.col027::TEXT],
                    5,
                    ARRAY[OLD.col027::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t077',
                    ARRAY['col027'],
                    5,
                    ARRAY[OLD.col027::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t077_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t077
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t077_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t078_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t078',
                    ARRAY['col003', 'col007', 'col011'],
                    ARRAY[NEW.col003::TEXT, NEW.col007::TEXT, NEW.col011::TEXT],
                    4
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t078',
                    ARRAY['col003', 'col007', 'col011'],
                    ARRAY[NEW.col003::TEXT, NEW.col007::TEXT, NEW.col011::TEXT],
                    4,
                    ARRAY[OLD.col003::TEXT, OLD.col007::TEXT, OLD.col011::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t078',
                    ARRAY['col003', 'col007', 'col011'],
                    4,
                    ARRAY[OLD.col003::TEXT, OLD.col007::TEXT, OLD.col011::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t078_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t078
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t078_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t079_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t079',
                    ARRAY['col008'],
                    ARRAY[NEW.col008::TEXT],
                    15
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t079',
                    ARRAY['col008'],
                    ARRAY[NEW.col008::TEXT],
                    15,
                    ARRAY[OLD.col008::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t079',
                    ARRAY['col008'],
                    15,
                    ARRAY[OLD.col008::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t079_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t079
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t079_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t080_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t080',
                    ARRAY['col002', 'col011'],
                    ARRAY[NEW.col002::TEXT, NEW.col011::TEXT],
                    9
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t080',
                    ARRAY['col002', 'col011'],
                    ARRAY[NEW.col002::TEXT, NEW.col011::TEXT],
                    9,
                    ARRAY[OLD.col002::TEXT, OLD.col011::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t080',
                    ARRAY['col002', 'col011'],
                    9,
                    ARRAY[OLD.col002::TEXT, OLD.col011::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t080_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t080
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t080_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t081_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t081',
                    ARRAY['col002', 'col011'],
                    ARRAY[NEW.col002::TEXT, NEW.col011::TEXT],
                    15
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t081',
                    ARRAY['col002', 'col011'],
                    ARRAY[NEW.col002::TEXT, NEW.col011::TEXT],
                    15,
                    ARRAY[OLD.col002::TEXT, OLD.col011::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t081',
                    ARRAY['col002', 'col011'],
                    15,
                    ARRAY[OLD.col002::TEXT, OLD.col011::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t081_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t081
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t081_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t083_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t083',
                    ARRAY['col012', 'col013'],
                    ARRAY[NEW.col012::TEXT, NEW.col013::TEXT],
                    6
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t083',
                    ARRAY['col012', 'col013'],
                    ARRAY[NEW.col012::TEXT, NEW.col013::TEXT],
                    6,
                    ARRAY[OLD.col012::TEXT, OLD.col013::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t083',
                    ARRAY['col012', 'col013'],
                    6,
                    ARRAY[OLD.col012::TEXT, OLD.col013::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t083_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t083
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t083_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t084_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t084',
                    ARRAY['col006'],
                    ARRAY[NEW.col006::TEXT],
                    12
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t084',
                    ARRAY['col006'],
                    ARRAY[NEW.col006::TEXT],
                    12,
                    ARRAY[OLD.col006::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t084',
                    ARRAY['col006'],
                    12,
                    ARRAY[OLD.col006::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t084_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t084
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t084_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t085_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t085',
                    ARRAY['col014'],
                    ARRAY[NEW.col014::TEXT],
                    12
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t085',
                    ARRAY['col014'],
                    ARRAY[NEW.col014::TEXT],
                    12,
                    ARRAY[OLD.col014::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t085',
                    ARRAY['col014'],
                    12,
                    ARRAY[OLD.col014::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t085_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t085
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t085_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t086_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t086',
                    ARRAY['col009', 'col011', 'col013'],
                    ARRAY[NEW.col009::TEXT, NEW.col011::TEXT, NEW.col013::TEXT],
                    15
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t086',
                    ARRAY['col009', 'col011', 'col013'],
                    ARRAY[NEW.col009::TEXT, NEW.col011::TEXT, NEW.col013::TEXT],
                    15,
                    ARRAY[OLD.col009::TEXT, OLD.col011::TEXT, OLD.col013::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t086',
                    ARRAY['col009', 'col011', 'col013'],
                    15,
                    ARRAY[OLD.col009::TEXT, OLD.col011::TEXT, OLD.col013::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t086_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t086
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t086_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t087_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t087',
                    ARRAY['col012', 'col017'],
                    ARRAY[NEW.col012::TEXT, NEW.col017::TEXT],
                    14
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t087',
                    ARRAY['col012', 'col017'],
                    ARRAY[NEW.col012::TEXT, NEW.col017::TEXT],
                    14,
                    ARRAY[OLD.col012::TEXT, OLD.col017::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t087',
                    ARRAY['col012', 'col017'],
                    14,
                    ARRAY[OLD.col012::TEXT, OLD.col017::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t087_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t087
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t087_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t088_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t088',
                    ARRAY['col015', 'col027'],
                    ARRAY[NEW.col015::TEXT, NEW.col027::TEXT],
                    7
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t088',
                    ARRAY['col015', 'col027'],
                    ARRAY[NEW.col015::TEXT, NEW.col027::TEXT],
                    7,
                    ARRAY[OLD.col015::TEXT, OLD.col027::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t088',
                    ARRAY['col015', 'col027'],
                    7,
                    ARRAY[OLD.col015::TEXT, OLD.col027::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t088_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t088
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t088_changes();
        

        CREATE OR REPLACE FUNCTION s4._gbo_log_s4_t089_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's4.t089',
                    ARRAY['col001'],
                    ARRAY[NEW.col001::TEXT],
                    13
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t089',
                    ARRAY['col001'],
                    ARRAY[NEW.col001::TEXT],
                    13,
                    ARRAY[OLD.col001::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's4.t089',
                    ARRAY['col001'],
                    13,
                    ARRAY[OLD.col001::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s4_t089_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s4.t089
        FOR EACH ROW EXECUTE PROCEDURE s4._gbo_log_s4_t089_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t090_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t090',
                    ARRAY['col002', 'col006', 'col010'],
                    ARRAY[NEW.col002::TEXT, NEW.col006::TEXT, NEW.col010::TEXT],
                    15
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t090',
                    ARRAY['col002', 'col006', 'col010'],
                    ARRAY[NEW.col002::TEXT, NEW.col006::TEXT, NEW.col010::TEXT],
                    15,
                    ARRAY[OLD.col002::TEXT, OLD.col006::TEXT, OLD.col010::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t090',
                    ARRAY['col002', 'col006', 'col010'],
                    15,
                    ARRAY[OLD.col002::TEXT, OLD.col006::TEXT, OLD.col010::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t090_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t090
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t090_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t091_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t091',
                    ARRAY['col003', 'col006', 'col009'],
                    ARRAY[NEW.col003::TEXT, NEW.col006::TEXT, NEW.col009::TEXT],
                    13
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t091',
                    ARRAY['col003', 'col006', 'col009'],
                    ARRAY[NEW.col003::TEXT, NEW.col006::TEXT, NEW.col009::TEXT],
                    13,
                    ARRAY[OLD.col003::TEXT, OLD.col006::TEXT, OLD.col009::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t091',
                    ARRAY['col003', 'col006', 'col009'],
                    13,
                    ARRAY[OLD.col003::TEXT, OLD.col006::TEXT, OLD.col009::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t091_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t091
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t091_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t092_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t092',
                    ARRAY['col007', 'col011'],
                    ARRAY[NEW.col007::TEXT, NEW.col011::TEXT],
                    13
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t092',
                    ARRAY['col007', 'col011'],
                    ARRAY[NEW.col007::TEXT, NEW.col011::TEXT],
                    13,
                    ARRAY[OLD.col007::TEXT, OLD.col011::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t092',
                    ARRAY['col007', 'col011'],
                    13,
                    ARRAY[OLD.col007::TEXT, OLD.col011::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t092_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t092
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t092_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t093_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t093',
                    ARRAY['col004', 'col007', 'col008'],
                    ARRAY[NEW.col004::TEXT, NEW.col007::TEXT, NEW.col008::TEXT],
                    9
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t093',
                    ARRAY['col004', 'col007', 'col008'],
                    ARRAY[NEW.col004::TEXT, NEW.col007::TEXT, NEW.col008::TEXT],
                    9,
                    ARRAY[OLD.col004::TEXT, OLD.col007::TEXT, OLD.col008::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t093',
                    ARRAY['col004', 'col007', 'col008'],
                    9,
                    ARRAY[OLD.col004::TEXT, OLD.col007::TEXT, OLD.col008::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t093_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t093
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t093_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t094_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t094',
                    ARRAY['col013'],
                    ARRAY[NEW.col013::TEXT],
                    14
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t094',
                    ARRAY['col013'],
                    ARRAY[NEW.col013::TEXT],
                    14,
                    ARRAY[OLD.col013::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t094',
                    ARRAY['col013'],
                    14,
                    ARRAY[OLD.col013::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t094_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t094
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t094_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t095_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t095',
                    ARRAY['col009', 'col013', 'col017'],
                    ARRAY[NEW.col009::TEXT, NEW.col013::TEXT, NEW.col017::TEXT],
                    7
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t095',
                    ARRAY['col009', 'col013', 'col017'],
                    ARRAY[NEW.col009::TEXT, NEW.col013::TEXT, NEW.col017::TEXT],
                    7,
                    ARRAY[OLD.col009::TEXT, OLD.col013::TEXT, OLD.col017::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t095',
                    ARRAY['col009', 'col013', 'col017'],
                    7,
                    ARRAY[OLD.col009::TEXT, OLD.col013::TEXT, OLD.col017::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t095_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t095
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t095_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t096_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t096',
                    ARRAY['col001', 'col003'],
                    ARRAY[NEW.col001::TEXT, NEW.col003::TEXT],
                    4
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t096',
                    ARRAY['col001', 'col003'],
                    ARRAY[NEW.col001::TEXT, NEW.col003::TEXT],
                    4,
                    ARRAY[OLD.col001::TEXT, OLD.col003::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t096',
                    ARRAY['col001', 'col003'],
                    4,
                    ARRAY[OLD.col001::TEXT, OLD.col003::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t096_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t096
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t096_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t097_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t097',
                    ARRAY['col016'],
                    ARRAY[NEW.col016::TEXT],
                    15
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t097',
                    ARRAY['col016'],
                    ARRAY[NEW.col016::TEXT],
                    15,
                    ARRAY[OLD.col016::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t097',
                    ARRAY['col016'],
                    15,
                    ARRAY[OLD.col016::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t097_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t097
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t097_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t098_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t098',
                    ARRAY['col004', 'col010', 'col011'],
                    ARRAY[NEW.col004::TEXT, NEW.col010::TEXT, NEW.col011::TEXT],
                    6
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t098',
                    ARRAY['col004', 'col010', 'col011'],
                    ARRAY[NEW.col004::TEXT, NEW.col010::TEXT, NEW.col011::TEXT],
                    6,
                    ARRAY[OLD.col004::TEXT, OLD.col010::TEXT, OLD.col011::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t098',
                    ARRAY['col004', 'col010', 'col011'],
                    6,
                    ARRAY[OLD.col004::TEXT, OLD.col010::TEXT, OLD.col011::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t098_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t098
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t098_changes();
        

        CREATE OR REPLACE FUNCTION s2._gbo_log_s2_t099_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's2.t099',
                    ARRAY['col002', 'col019', 'col020'],
                    ARRAY[NEW.col002::TEXT, NEW.col019::TEXT, NEW.col020::TEXT],
                    6
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t099',
                    ARRAY['col002', 'col019', 'col020'],
                    ARRAY[NEW.col002::TEXT, NEW.col019::TEXT, NEW.col020::TEXT],
                    6,
                    ARRAY[OLD.col002::TEXT, OLD.col019::TEXT, OLD.col020::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's2.t099',
                    ARRAY['col002', 'col019', 'col020'],
                    6,
                    ARRAY[OLD.col002::TEXT, OLD.col019::TEXT, OLD.col020::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s2_t099_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s2.t099
        FOR EACH ROW EXECUTE PROCEDURE s2._gbo_log_s2_t099_changes();
        

        CREATE OR REPLACE FUNCTION s3._gbo_log_s3_t100_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's3.t100',
                    ARRAY['col005', 'col011'],
                    ARRAY[NEW.col005::TEXT, NEW.col011::TEXT],
                    8
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t100',
                    ARRAY['col005', 'col011'],
                    ARRAY[NEW.col005::TEXT, NEW.col011::TEXT],
                    8,
                    ARRAY[OLD.col005::TEXT, OLD.col011::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's3.t100',
                    ARRAY['col005', 'col011'],
                    8,
                    ARRAY[OLD.col005::TEXT, OLD.col011::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s3_t100_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s3.t100
        FOR EACH ROW EXECUTE PROCEDURE s3._gbo_log_s3_t100_changes();
        

        CREATE OR REPLACE FUNCTION s1._gbo_log_s1_t082_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    's1.t082',
                    ARRAY['col002', 'col013'],
                    ARRAY[NEW.col002::TEXT, NEW.col013::TEXT],
                    16
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t082',
                    ARRAY['col002', 'col013'],
                    ARRAY[NEW.col002::TEXT, NEW.col013::TEXT],
                    16,
                    ARRAY[OLD.col002::TEXT, OLD.col013::TEXT]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    's1.t082',
                    ARRAY['col002', 'col013'],
                    16,
                    ARRAY[OLD.col002::TEXT, OLD.col013::TEXT]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_s1_t082_trigger
        AFTER INSERT OR UPDATE OR DELETE ON s1.t082
        FOR EACH ROW EXECUTE PROCEDURE s1._gbo_log_s1_t082_changes();
        
